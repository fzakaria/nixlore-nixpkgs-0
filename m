From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picotool: 2.1.1 -> 2.2.0-a4
Date: Fri, 10 Oct 2025 21:12:28 +0000
Message-ID: <450680.r3325940563@nixpkgs.nixlore.dev>
In-Reply-To: <450680@nixpkgs.nixlore.dev>
References: <450680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450680#pullrequestreview-3325940563
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is the right patch

Picotool has required cmake 3.12  since its inception https://github.com/raspberrypi/picotool/blob/25aa087b2c517b4901874a99536e869d4d27b678/CMakeLists.txt#L1

and should thus work out of the box with cmake4 no patches needed?
