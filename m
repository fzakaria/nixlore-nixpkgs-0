From: "descention" <descention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/llama-cpp: add multi-instance support
Date: Mon, 13 Apr 2026 18:18:33 +0000
Message-ID: <488117.c4238642287@nixpkgs.nixlore.dev>
In-Reply-To: <488117@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117#issuecomment-4238642287
X-GitHub-Login: descention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you use the `device` property in modelsPreset to address which GPU to bind to?

Is there a reason this [device](https://github.com/ggml-org/llama.cpp/discussions/20556#discussioncomment-16132617) property doesn't solve your needs to split the models to specific GPUs?
