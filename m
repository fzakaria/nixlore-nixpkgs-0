From: "lveneris" <lveneris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Tue, 13 Oct 2026 08:21:40 +0000
Message-ID: <498572.c6141402470@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-6141402470
X-GitHub-Login: lveneris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems to require Chromium 155

The other two packages present are also at Chromium 155, so this should be fine. I will begin a test build on my laptop regardless while I wait for the workflow to get there.

Update: No it does not, but it fails at `../3pp/patches/typescript_native_preview.patch : No such file or directory` rather than anything llvm related.
