From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ci: `eval.baseline` does not execute on Darwin
Date: Wed, 03 Sep 2025 22:28:34 +0000
Message-ID: <440002.c3251010511@nixpkgs.nixlore.dev>
In-Reply-To: <440002@nixpkgs.nixlore.dev>
References: <440002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440002#issuecomment-3251010511
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ~was~ am at the airport and I have my Mac with me... and I wanted to play with the CI's ability to do local eval.

It looks like `time` isn't available, along with `free`.

We switched to using Busybox in https://github.com/NixOS/nixpkgs/pull/431769.
