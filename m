From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] beets{,Packages}: rewrite / reform
Date: Tue, 28 Oct 2025 08:39:32 +0000
Message-ID: <452540.c3455204854@nixpkgs.nixlore.dev>
In-Reply-To: <452540@nixpkgs.nixlore.dev>
References: <452540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452540#issuecomment-3455204854
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin failures are due to `gst-python` failing on Darwin. I'm optimistic that these failures will go away once `gst-python` will be fixed:

- https://github.com/NixOS/nixpkgs/issues/454955
- https://github.com/NixOS/nixpkgs/pull/451261
