From: "L-Trump" <L-Trump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.8.2 -> 3.8.12
Date: Mon, 23 Nov 2026 10:14:00 +0000
Message-ID: <576868.c7097663898@nixpkgs.nixlore.dev>
In-Reply-To: <576868@nixpkgs.nixlore.dev>
References: <576868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576868#issuecomment-7097663898
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your contribution! Three requests:
- Please squash the 17 commits into one or a few.
- Please trim the AI-generated comments for readability; it would be better to rephrase them in your own words.
- Is the onnxruntime override worth it? Dropping OpenVINO saves ~170 MiB of unpacked closure, but nothing else in nixpkgs uses that variant (dozens of packages consume onnxruntime), so it can't be shared with anything else.
