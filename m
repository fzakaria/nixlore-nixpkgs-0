From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlequalizer: 1.0.0 -> 1.1.0
Date: Sat, 15 Nov 2025 21:13:04 +0000
Message-ID: <461805.c3536894766@nixpkgs.nixlore.dev>
In-Reply-To: <461805@nixpkgs.nixlore.dev>
References: <461805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461805#issuecomment-3536894766
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The settings screen displays the version number and the commit hash:

https://github.com/user-attachments/assets/d857e53b-76ed-4125-aa95-6177a777ac37

I passed on the version as a cmake argument and I got the hash by including git and adding ``leaveDotGit = true;``.
