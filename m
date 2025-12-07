From: "7karni" <7karni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_mindustry_152.2_=E2=86=92_153?=
Date: Sun, 07 Dec 2025 05:47:11 +0000
Message-ID: <465190.c3621642279@nixpkgs.nixlore.dev>
In-Reply-To: <465190@nixpkgs.nixlore.dev>
References: <465190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465190#issuecomment-3621642279
X-GitHub-Login: 7karni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stupidcomputer looks like you were trying to add dependencies one by one based on error logs? 
a good place to start would be reading how gradle mitm caches work - and how we can upgrade gradle dependencies using a handy script: https://nixos.org/manual/nixpkgs/unstable/#gradle

beyond that, there were some changes upstream that necessitated explicit blocking of builds on incompatible platforms and slightly altered src paths for installing native libs
hope this helps 👍
