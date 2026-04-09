From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imnodes: unstable-2024-03-12 -> unstable-2025-06-25
Date: Thu, 09 Apr 2026 00:14:00 +0000
Message-ID: <505138.c4210550103@nixpkgs.nixlore.dev>
In-Reply-To: <505138@nixpkgs.nixlore.dev>
References: <505138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505138#issuecomment-4210550103
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> actually, scratch that, nixpkgs-review is not happy because apparently https://github.com/NixOS/nixpkgs/pull/507064 broke imgui. the error is different of course, but you're right in some way

I'd say, feel free to undraft if the no-rebase version works.
The new errors can be solved separately.
That we don't wait for imgui fixes when updating vcpkg is somewhat established: depending on vcpkg for cmake rules is somewhat unfortunate in itself.
