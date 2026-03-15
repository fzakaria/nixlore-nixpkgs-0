From: "zerotao" <zerotao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lmstudio: rocm not working
Date: Sun, 15 Mar 2026 20:52:09 +0000
Message-ID: <434789.c4063865472@nixpkgs.nixlore.dev>
In-Reply-To: <434789@nixpkgs.nixlore.dev>
References: <434789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434789#issuecomment-4063865472
X-GitHub-Login: zerotao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from what I can see, it is failing as the patchelf process does not include the required rocm (and other) libraries during re-packaging.
