From: "Skullman-G" <Skullman-G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubal: init at 0.7.2
Date: Tue, 12 May 2026 09:01:27 +0000
Message-ID: <518335.c4428930962@nixpkgs.nixlore.dev>
In-Reply-To: <518335@nixpkgs.nixlore.dev>
References: <518335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518335#issuecomment-4428930962
X-GitHub-Login: Skullman-G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Hythera, when I was trying to evaluate it, I somehow got your error, but in reverse.
Same thing happened in the ofborg logs.
So I had to revert the changes again.
Now the evaluation works for me.

```
error: hash mismatch in fixed-output derivation '/nix/store/5y02syf9n8bj9ndcbn4xjs7mbnai66y7-yubal-web-node_modules-0.7…
┃          specified: sha256-4j8V+qQywVFp5AfalAFHmdZTczvN+hFX8Kb/5m90aNA=
┃             got:    sha256-UxKGFOtlQuoFSG/yDCpzdD0KudaqUAYQMg4EocxHl2M=
```
