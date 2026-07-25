From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discoverability on which modular services are supported where
Date: Sat, 25 Jul 2026 13:01:51 +0000
Message-ID: <545204.c5078576532@nixpkgs.nixlore.dev>
In-Reply-To: <545204@nixpkgs.nixlore.dev>
References: <545204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545204#issuecomment-5078576532
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had previously also discussed this in connection to the separate topic of having ad hoc per-platform conditionals in modules.
That's something we'd wish to avoid in Nixpkgs, but I think is perfectly valid for third-party modules that are distributed through separate repos. Those would presumably be difficult to integrate into a pattern like #540863, so maybe we should document this is a necessary difference between how third-party services and third-party service manager integrations are written.
- service manager distributions: #540863
- individual module projects: `// optionalAttrs (options?...)` etc (we could still make that more accurate and ergonomic)
