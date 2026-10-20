From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpupad: 3.4.1 -> 4.7.0
Date: Tue, 20 Oct 2026 21:55:41 +0000
Message-ID: <555353.c6302559667@nixpkgs.nixlore.dev>
In-Reply-To: <555353@nixpkgs.nixlore.dev>
References: <555353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555353#issuecomment-6302559667
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a commit with several improvements I could come up with.
Feel free to change it as you like, and then squash it into your commit when you think it's fine.

Also, IMHO, packaging the directx* and spirv-reflect packages is out of scope of this PR, since we never use them directly.
Did you package them so that they can be updated regularly?
