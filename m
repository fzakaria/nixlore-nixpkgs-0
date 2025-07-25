From: "taciturnaxolotl" <taciturnaxolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidraw: init at 1.2.12
Date: Fri, 25 Jul 2025 15:35:02 +0000
Message-ID: <425819.c3118706421@nixpkgs.nixlore.dev>
In-Reply-To: <425819@nixpkgs.nixlore.dev>
References: <425819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425819#issuecomment-3118706421
X-GitHub-Login: taciturnaxolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

categories being empty is an upstream problem but I sent in a pr to fix it: https://github.com/CyberTimon/RapidRAW/pull/147

as for the incompatible onnxruntime not sure what to do about that; just remove it in postfixup?
