From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5_2: init at 2.2.0
Date: Wed, 28 Oct 2026 21:39:11 +0000
Message-ID: <482818.c6481327345@nixpkgs.nixlore.dev>
In-Reply-To: <482818@nixpkgs.nixlore.dev>
References: <482818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482818#issuecomment-6481327345
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix! The help is appreciated.
Let's get this merged.

From a security point of view: the next step should be switch over and use hdf5-2.2.0 as a default. Since that still may break quite a few (important) packages we should keep 1.14 around.
