From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: add converted OpenVINO SSDLite MobileNetV2 model
Date: Tue, 09 Sep 2025 10:42:31 +0000
Message-ID: <441384.c3270085214@nixpkgs.nixlore.dev>
In-Reply-To: <441384@nixpkgs.nixlore.dev>
References: <441384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441384#issuecomment-3270085214
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The unstable package also requires the unstable module and I assume that's what you missed.

Yes, indeed, it was working then, thank you. Btw. I have no idea why it seemed to work at first but I don't actually get this model conversion working now. How about if we include the [converted model from Hugging Face](https://huggingface.co/katuni4ka/ssdlite_mobilenet_v2_fp16) that is actually working?
