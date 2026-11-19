From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emerge: 2.8.9 -> 3.0.8
Date: Thu, 19 Nov 2026 17:21:42 +0000
Message-ID: <589464.c7016604753@nixpkgs.nixlore.dev>
In-Reply-To: <589464@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464#issuecomment-7016604753
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is 3.0.10 available now but in 3.0.9 https://github.com/FennisRobert/EMerge/commit/addbe25b3a41a85184324bf8907506b00bc0a19b#diff-06572a96a58dc510037d5efa622f9bec8519bc1beab13c9f251e97e657a9d4edR19 causes a test to break with latest tagged version of emsutil. I will bump it when emsutil gets a new tag.

So we have huge breaking changes from 3.0.0 onwards, mainly removal of cli, and rust rewrite of core functionality `emr`. So we will merge it to master once 26.11 is tagged.
