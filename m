From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate: crash with semantic_search enabled
Date: Mon, 05 Jan 2026 01:04:49 +0000
Message-ID: <476181.c3708622419@nixpkgs.nixlore.dev>
In-Reply-To: <476181@nixpkgs.nixlore.dev>
References: <476181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476181#issuecomment-3708622419
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, i see them now.

```
# ls /var/cache/frigate/model_cache/jinaai/jina-clip-v1/ -lh
total 345M
-rw-r----- 1 frigate frigate  527 Dec 31 23:38 preprocessor_config.json
-rw-r----- 1 frigate frigate 262M Dec 31 23:38 text_model_fp16.onnx
drwxr-x--- 4 frigate frigate    8 Dec 31 23:38 tokenizer
-rw-r----- 1 frigate frigate  84M Dec 31 23:38 vision_model_quantized.onnx
```
