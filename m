From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gzdoom: add missing cmakeFlags for darwin; use cmakeBool in cmakeFlags
Date: Sun, 05 Apr 2026 06:00:14 +0000
Message-ID: <506172.c4188357962@nixpkgs.nixlore.dev>
In-Reply-To: <506172@nixpkgs.nixlore.dev>
References: <506172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506172#issuecomment-4188357962
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't aware of this. 

`uzdoom` is still on the same version (`4.14.3`) as it was when I added it in https://github.com/NixOS/nixpkgs/pull/466404, but we did eventually get the audio working on macOS in this PR, right?
Also, `openal` didn't get updated since then either, so I wonder what lead to the regression.
