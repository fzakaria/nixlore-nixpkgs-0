From: "cornservant" <cornservant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: usearch: missing headers
Date: Sun, 22 Nov 2026 19:09:20 +0000
Message-ID: <591729.c7084151445@nixpkgs.nixlore.dev>
In-Reply-To: <591729@nixpkgs.nixlore.dev>
References: <591729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591729#issuecomment-7084151445
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm for Tracy 0.14.1 and 0.15.0 that usearch/index_dense.hpp is the only header file needed from usearch.

https://github.com/wolfpld/tracy/blob/f2a4f2529e7e71844c9e434b877770a21ecf7587/profiler/src/profiler/TracyLlmEmbeddings.hpp#L5

https://github.com/wolfpld/tracy/blob/30997d5ca6bb632cc10807a1da8a6d3de0aeeb3c/profiler/src/profiler/TracyLlmEmbeddings.hpp#L5
