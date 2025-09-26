From: "masrlinu" <masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apx: fails to start, "One or more core components are not available."
Date: Fri, 26 Sep 2025 14:04:06 +0000
Message-ID: <445912.c3338891303@nixpkgs.nixlore.dev>
In-Reply-To: <445912@nixpkgs.nixlore.dev>
References: <445912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445912#issuecomment-3338891303
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my [update](https://github.com/masrlinu/nixpkgs-apx/commit/9ef70c91b69ba5cfa663a1027e5e99e843d67c5c). It is still not working.
I tried adding the configuration files, but they still aren’t being loaded. Maybe [apx.json](https://github.com/Vanilla-OS/apx/blob/ef546069893bf9ac374394fb31610331c8dd1a59/config/apx.json) from the main apx repository is missing.

If we can get this working, that would be perfect! These configuration files would then be stored system-wide, and if someone wants their own configuration, they can create one in ```~/.local/share/apx```.

Do you have any advice what I did wrong?
