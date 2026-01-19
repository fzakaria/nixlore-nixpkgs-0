From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gradle's failure to disable repositories failing to answer can expose builds to malicious artifacts
Date: Mon, 19 Jan 2026 19:36:49 +0000
Message-ID: <481067.c3769835090@nixpkgs.nixlore.dev>
In-Reply-To: <481067@nixpkgs.nixlore.dev>
References: <481067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481067#issuecomment-3769835090
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also it doesn't look like they are going to ship a fix for the 7.x line which begs the question whether we should stop supporting that version.

gradle_7 is marked knownVulnerabilities already. The project to remove gradle_7 is tracked at https://github.com/NixOS/nixpkgs/issues/358845.
