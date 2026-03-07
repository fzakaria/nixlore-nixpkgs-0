From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cryptomator: Leaking of cleartext paths into log file in non-debug mode
Date: Sat, 07 Mar 2026 16:08:41 +0000
Message-ID: <497607.c4016802766@nixpkgs.nixlore.dev>
In-Reply-To: <497607@nixpkgs.nixlore.dev>
References: <497607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497607#issuecomment-4016802766
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So this issue will be resolved automatically once version 1.19.0 is released as a stable version (i.e., no longer a pre-release), correct?

Yes, the release candidate also mentions it:

> Fixed leaking of cleartextpaths into log files ([GHSA-j83j-mwhc-rcgw](https://github.com/cryptomator/cryptomator/security/advisories/GHSA-j83j-mwhc-rcgw))

- https://github.com/cryptomator/cryptomator/releases/tag/1.19.0-rc1.1

Since it's a 2.2/10 severity, I don't think we should pick the fixing commit to patch the current version or update to a release candidate, waiting for 1.19.0 is fine.
