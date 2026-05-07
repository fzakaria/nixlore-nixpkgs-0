From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhandy: enable strictDeps
Date: Thu, 07 May 2026 19:21:10 +0000
Message-ID: <509549.c4400357193@nixpkgs.nixlore.dev>
In-Reply-To: <509549@nixpkgs.nixlore.dev>
References: <509549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509549#issuecomment-4400357193
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the build logs diverge with this line: `LibreOffice stderr: b'mkdir: cannot create directory \xe2\x80\x98/run/user\xe2\x80\x99: Permission denied\n'`.
This looks very smelly to me, is it dependent on the permissions on the root directory and how the file system behaves?

This PR is not responsible at least, :shipit:
