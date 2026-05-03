From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Remove length limit for users and groups
Date: Sun, 03 May 2026 20:52:29 +0000
Message-ID: <513075.r4216824134@nixpkgs.nixlore.dev>
In-Reply-To: <513075@nixpkgs.nixlore.dev>
References: <513075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513075#pullrequestreview-4216824134
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is appropriate. In many cases we're too eager to add eval time assertions for issues like this in Nixpkgs. This is one of those cases IMO.

Reviewed-by: nikstur <nikstur@users.noreply.github.com>
