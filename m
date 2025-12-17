From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype: 0.50.5 -> 0.52.4
Date: Wed, 17 Dec 2025 12:25:16 +0000
Message-ID: <453017.c3665118947@nixpkgs.nixlore.dev>
In-Reply-To: <453017@nixpkgs.nixlore.dev>
References: <453017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453017#issuecomment-3665118947
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453017`
Commit: `4e60f592d50d519668dc8e2ce34913a7e3ded941`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
Now all seems to run well. We should be able to merge the PR. Somewhat interesting that the default `protobuf` package has not been updated to 0.33 yet, but possibly the issues with the differences between protoc 0.32 and protoc 0.33 no longer break Anytype.

Waiting at least for a while for one more review just to be sure before merging.
