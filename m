From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: override existing symlink in v1.3+
Date: Fri, 25 Jul 2025 06:23:37 +0000
Message-ID: <428147.c3116557254@nixpkgs.nixlore.dev>
In-Reply-To: <428147@nixpkgs.nixlore.dev>
References: <428147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428147#issuecomment-3116557254
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Prince213 I don't mind. It will need to be done alongside an update to 1.3 when it reaches the stable track. I wanted to go ahead and reduce the update effort for the contributor who is going to work on that, given that this small patch makes it compatible with all cursor versions. Ideally this preInstall should be removed alltogether (but it's too early now).
