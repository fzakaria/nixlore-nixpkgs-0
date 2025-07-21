From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/stalwart: split config into separate file
Date: Mon, 21 Jul 2025 08:59:43 +0000
Message-ID: <427050.c3095798072@nixpkgs.nixlore.dev>
In-Reply-To: <427050@nixpkgs.nixlore.dev>
References: <427050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427050#issuecomment-3095798072
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, very sure. We're splitting the files here not to work on them separately, but to show the config-under-test as a tested example in on ngi.nixos.org (example: https://ngi.nixos.org/project/Inventaire/#examples). When we do copy it we would also copy the test. There are a bunch of strings attached here for downstream NGIpkgs if you look more closely, but I think incentives are aligned: we all want simpler test cases that are more readable and still cover quite a bit of basic functionality, and we're here to help with that. And we eventually want tested documentation, and these are the first steps in that direction. The goal with NGIpkgs is to upstream everything that makes sense, there's no point to have a shadow NixOS.
