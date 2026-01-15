From: "kulczwoj" <kulczwoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Thu, 15 Jan 2026 15:22:35 +0000
Message-ID: <480103.c3755386226@nixpkgs.nixlore.dev>
In-Reply-To: <480103@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#issuecomment-3755386226
X-GitHub-Login: kulczwoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Note: Publishing standalone libtensorflow packages was dropped in [TensorFlow 2.19.0](https://github.com/tensorflow/tensorflow/releases/tag/v2.19.0), so the binary version used in this package is the latest one.
> 
> To me this is a blocker for reintroducing libtensorflow-bin in that way.

I can include it inside `pixinsight` package as auxiliary derivation then, if this would be acceptable. Until a better way is found to provide libtensorflow working with PixInsight plugins.
