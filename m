From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.45 -> 5.47
Date: Wed, 06 May 2026 14:45:08 +0000
Message-ID: <514964.c4389221369@nixpkgs.nixlore.dev>
In-Reply-To: <514964@nixpkgs.nixlore.dev>
References: <514964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514964#issuecomment-4389221369
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like a breaking change for anyone depending on that specific format detection, but I don't have any perspective on how carefully python-magic picks the formats to test. It does look like a user added this one in PR 207 on their repo. (Not linking to avoid pinging them on a 6 year old PR, but feel free to link it if you think that's the right thing to do.)

They probably need to know, but IDK if they normally pin to a specific file/magic version and if they've had one of these version incompatibilities before. They'd probably need to either accept both or version test?
