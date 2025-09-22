From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: upgrade to zulu25
Date: Mon, 22 Sep 2025 23:29:50 +0000
Message-ID: <444844.c3321879925@nixpkgs.nixlore.dev>
In-Reply-To: <444844@nixpkgs.nixlore.dev>
References: <444844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444844#issuecomment-3321879925
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sparrow is built with temurin 22, which isn't an LTS release. So, if JFX 23 and 24 get dropped that we'd be using JDK 25 with JFX 21. I have concerns about that.

An approach which may work is to use the Temurin JDK which comes bundled with sparrow. Currently the sparrow package removes the bundled JDK, but since Nixpkgs has a package for Temurin, it suggests that it may be possible to get the bundled JDK to work.
