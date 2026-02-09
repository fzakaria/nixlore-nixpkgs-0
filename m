From: "RobertCraigie" <RobertCraigie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktfmt: 0.51 -> 0.61
Date: Mon, 09 Feb 2026 13:45:03 +0000
Message-ID: <483326.c3871810783@nixpkgs.nixlore.dev>
In-Reply-To: <483326@nixpkgs.nixlore.dev>
References: <483326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483326#issuecomment-3871810783
X-GitHub-Login: RobertCraigie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like ktfmt explicitly requires JDK 17, and for some reason it is happy on darwin but not on linux, not sure why. I added `jdk17` as an input and the build was successful for me locally on aarch64-linux.
