From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: Use special gcc flag to avoid ub on march=native builds
Date: Thu, 16 Oct 2025 23:20:00 +0000
Message-ID: <452672.c3413207393@nixpkgs.nixlore.dev>
In-Reply-To: <452672@nixpkgs.nixlore.dev>
References: <452672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452672#issuecomment-3413207393
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I originally ran into it setting gcc.arch for my system builds. It sped my self host stuff up by a few percent, and gives my laptop fairly dramatically better battery life. I expect more people to experiment with gcc.arch because of cachyos coming into style. But I recently removed gcc arch from all my system definitions, because recently things were breaking extra quickly and I could keep up patching tests and fixing actual broken builds. I won't test this any time soon for that reason.

I'm not sure I understand your point? Are you asking how this is relevant? I know march builds are rare but this itself is a gcc bug with code generation, we are lucky we can just use clang and avoid the problem. I was doing this to prepare for building a cluster with hopefully nixos and catching bad packages like this that fail on march builds.
