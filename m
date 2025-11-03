From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: go build with 1.25 no longer static
Date: Mon, 03 Nov 2025 18:11:47 +0000
Message-ID: <456953.c3481864246@nixpkgs.nixlore.dev>
In-Reply-To: <456953@nixpkgs.nixlore.dev>
References: <456953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456953#issuecomment-3481864246
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah that's the cause. To me this is working as expected, but it might not be ok. Is it a common practice to rely on go binaries built with nixpkgs go being entirely self contained like this?

yes, golang is one of the languages who can really work as a statically compiled binary out of the box, it should not fall back to "include all libs but still depend on the dynamic linker - which is not required"
