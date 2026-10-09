From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder-gtk: fix tray icons
Date: Fri, 09 Oct 2026 04:25:41 +0000
Message-ID: <571637.r5465689334@nixpkgs.nixlore.dev>
In-Reply-To: <571637@nixpkgs.nixlore.dev>
References: <571637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571637#pullrequestreview-5465689334
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream code seems to have a comment saying that using the icon names alone doesn't work outside of KDE.  Have you tested this in other environments?  If not, a safer approach might be to replace the paths to absolute paths under `$out`.
