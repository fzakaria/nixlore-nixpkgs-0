From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: support darwin platforms
Date: Sat, 18 Oct 2025 09:22:37 +0000
Message-ID: <449760.c3418101574@nixpkgs.nixlore.dev>
In-Reply-To: <449760@nixpkgs.nixlore.dev>
References: <449760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449760#issuecomment-3418101574
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work on my aarch64-darwin machine. From Console.app, I get the following message:

```
/nix/store/pvcvjbc3ks6ckyd358sp6z9r4561vas0-thunderbird-bin-144.0/Applications/Thunderbird.app/Contents/MacOS/.thunderbird-old not valid: Error Domain=AppleMobileFileIntegrityError Code=-420 "The signature on the file is invalid" UserInfo={NSURL=file:///nix/store/pvcvjbc3ks6ckyd358sp6z9r4561vas0-thunderbird-bin-144.0/Applications/Thunderbird.app/Contents/MacOS/.thunderbird-old, NSLocalizedDescription=The signature on the file is invalid}
```
