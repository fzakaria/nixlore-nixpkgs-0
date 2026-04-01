From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] graylog(6_1, 6_0): mark vulnerable
Date: Wed, 01 Apr 2026 07:35:58 +0000
Message-ID: <501348.r4042290106@nixpkgs.nixlore.dev>
In-Reply-To: <501348@nixpkgs.nixlore.dev>
References: <501348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501348#pullrequestreview-4042290106
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my understanding, there's a pretty significant difference between a package being EOL and `knownVulnerabilities`.

If there are known vulnerabilities for those releases, they should be listed and this issue tagged `security`.

Otherwise, this is the wrong mechanism IMO.
