From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firebase-tools: note: candidate expects 1 argument, 4 provided
Date: Sat, 10 Jan 2026 18:42:35 +0000
Message-ID: <478586.c3733362578@nixpkgs.nixlore.dev>
In-Reply-To: <478586@nixpkgs.nixlore.dev>
References: <478586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478586#issuecomment-3733362578
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build error looks like it's in the `re2` npm package.

This release of `firebase-tools` has built in the past:

```sh
Build Status for firebase-tools.aarch64-darwin on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/firebase-tools.aarch64-darwin
✖ (Failed)     firebase-tools-15.1.0   2026-01-08  https://hydra.nixos.org/build/318496533
⏹ (Cancelled)  firebase-tools-15.1.0   2026-01-08  https://hydra.nixos.org/build/318436803
✖ (Failed)     firebase-tools-15.1.0   2025-12-31  https://hydra.nixos.org/build/317991473
✔              firebase-tools-15.1.0   2025-12-25  https://hydra.nixos.org/build/317074806
```

It may take a while to find the culprit, but I'm looking.
