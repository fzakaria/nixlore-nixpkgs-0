From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Thu, 09 Apr 2026 04:00:12 +0000
Message-ID: <485812.c4211365591@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4211365591
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The animeko build error was caused by a recent breaking change introduced in JetBrains JCEF. We may mark the package broken until the upstream fix it. 

https://github.com/JetBrains/jcef/commit/132ad8daae0e4b620c671a14ea2e5316c3ee9359#diff-14e3fd282ce2acb951f120a625bd28d78242e8708cee254fe82e74a40a5d3fc6L286-L289
