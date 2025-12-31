From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyspread: fix, adopt, modernize
Date: Wed, 31 Dec 2025 02:21:50 +0000
Message-ID: <466075.c3701277700@nixpkgs.nixlore.dev>
In-Reply-To: <466075@nixpkgs.nixlore.dev>
References: <466075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466075#issuecomment-3701277700
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, while it runs fine, the toolbars all use text instead of icons like screenshots on the app's website use (EG `<samp>New</samp>` & `<samp>Open</samp>`)

But not only are the icons installed,
`strace` shows they are opened and read by the app on startup,
and I can use `<samp>Insert image</samp>` which opens a file picker and I can insert one of the icons that were read, in to a cell in the spreadsheet and it renders fine, so SVG rendering for the app isn't broken either!
`<samp>File</samp>` → `<samp>Preferences...</samp>`, right clicking on the toolbars, and looking through the menus doesn't have any relevant option either.

only\* line of logging is
`qt.qpa.services: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: Connection already associated with an application ID")`

**I can open an issue about that with pyspread you aren't sure about that?**

To be clear, this isn't changed by system icon theme settings.
