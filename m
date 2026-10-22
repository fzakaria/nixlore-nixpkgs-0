From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyopenjtalk-plus: fix build with Cython 3.3.0
Date: Thu, 22 Oct 2026 01:16:11 +0000
Message-ID: <576063.c6330295939@nixpkgs.nixlore.dev>
In-Reply-To: <576063@nixpkgs.nixlore.dev>
References: <576063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576063#issuecomment-6330295939
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Raekellie Alternatively, if you're not using Japanese, you can also just `super.piper-tts.override { withJapanese = false; }` (and if you're at it, also turn off `withTrain`.)
