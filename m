From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate boot.cleanTmpDir?
Date: Mon, 21 Sep 2020 10:05:30 +0000
Message-ID: <96753.c696019991@nixpkgs.nixlore.dev>
In-Reply-To: <96753@nixpkgs.nixlore.dev>
References: <96753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96753#issuecomment-696019991
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Does systemd enable this clearing by default?

Given that cleanTmpDir currently defaults to false and that this setting destroys data, there should be a release note. There should then be a flag to disable it, and in the release notes give an example of how to disable it.
