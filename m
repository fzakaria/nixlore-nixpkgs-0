From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 30 Jul 2025 11:49:58 +0000
Message-ID: <429553.c3135944307@nixpkgs.nixlore.dev>
In-Reply-To: <429553@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#issuecomment-3135944307
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now picked this onto my auditd testsuite branch at https://github.com/LordGrimmauld/nixpkgs/commits/audit-testing-full/ and will be building the nixos test. Compiling the packages will take a bit, but the upstream testsuite is quite exhaustive. I just recently adopted audit and am still in the process of cleaning it all up. Your help is appreciated, but this also means a lot of my changes are not yet merged (like https://github.com/NixOS/nixpkgs/pull/420043 and https://github.com/NixOS/nixpkgs/pull/429438) or even submitted for review (such as the `audit-testsuite` things in my branch).
