From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uae: compilation error
Date: Sun, 02 Feb 2025 11:32:56 +0000
Message-ID: <378733.c2629355739@nixpkgs.nixlore.dev>
In-Reply-To: <378733@nixpkgs.nixlore.dev>
References: <378733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378733#issuecomment-2629355739
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably due to the bump to GCC 14 #356812.

`main.c` seems to lacks the relevant include for `reset_drawing`.
