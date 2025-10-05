From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchFromBitbucket: expand and add `fetchgit` backend
Date: Sun, 05 Oct 2025 14:20:04 +0000
Message-ID: <448621.c3369090954@nixpkgs.nixlore.dev>
In-Reply-To: <448621@nixpkgs.nixlore.dev>
References: <448621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448621#issuecomment-3369090954
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron 

Resolved merge conflict and modified failing test to pass (changed from "main" to a full git sha). 

And also both https://github.com/NixOS/nixpkgs/pull/448605 and https://github.com/NixOS/nixpkgs/pull/448603 deal with invalidated `fetchFromBitbucket` calls due to source migration similar to my work with `fetchFromSavannah`
