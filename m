From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.ai-edge-litert
Date: Sat, 27 Jun 2026 08:42:45 +0000
Message-ID: <535894.c4816156005@nixpkgs.nixlore.dev>
In-Reply-To: <535894@nixpkgs.nixlore.dev>
References: <535894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535894#issuecomment-4816156005
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This regressed in the openvino 2026.2.1 update, which ai-edge-litert is not expecting. I honestly expected them to release an updated [version](https://pypi.org/project/ai-edge-litert/#history) by now, but they surely have not.

We are not doing a source build for ai-edge-litert, so our options are fairly limited.

```
    libopenvino.so.2620 -> not found!
    libopenvino_tensorflow_lite_frontend.so.2620 -> not found!
```

This says it wants openvino 2026.2.0, but we have 2026.2.1.
