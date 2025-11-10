From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fan2go: 0.10.0 -> 0.11.1
Date: Mon, 10 Nov 2025 13:20:35 +0000
Message-ID: <460051.c3511615954@nixpkgs.nixlore.dev>
In-Reply-To: <460051@nixpkgs.nixlore.dev>
References: <460051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460051#issuecomment-3511615954
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly the nvml build of fan2go dlopen()s the library. On NixOS dlopen only works if you wrap the library, and that would make fan2go unfree. That's why I didn't bother with it. But I am in the same situation as you, I'd don't have nvidia hardware.
