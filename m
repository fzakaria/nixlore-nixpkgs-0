From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate: crash with semantic_search enabled
Date: Mon, 05 Jan 2026 19:22:46 +0000
Message-ID: <476181.c3711784964@nixpkgs.nixlore.dev>
In-Reply-To: <476181@nixpkgs.nixlore.dev>
References: <476181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476181#issuecomment-3711784964
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we're at the point were only source built Tensorflow might save us.

Onnxruntime and Tensorflow introducing two different protobuf versions, which, although they originate from the same version, might very well not be ABI compatible.
