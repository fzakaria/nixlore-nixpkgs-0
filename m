From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spark: initialize 4.0.1 as spark_4_0 and update default vers.
Date: Sat, 01 Nov 2025 13:15:13 +0000
Message-ID: <441064.c3476367473@nixpkgs.nixlore.dev>
In-Reply-To: <441064@nixpkgs.nixlore.dev>
References: <441064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441064#issuecomment-3476367473
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right. I tested on aarch64 and it builds for me too.
[build.log](https://github.com/user-attachments/files/23283059/build.log)

Must be some race condition in the test that triggered on this run on ofborg. We can merge this PR and debug this one-off failure separately.
