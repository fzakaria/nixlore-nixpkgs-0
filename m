From: "descention" <descention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/llama-cpp: add multi-instance support
Date: Mon, 13 Apr 2026 15:40:08 +0000
Message-ID: <488117.c4237686463@nixpkgs.nixlore.dev>
In-Reply-To: <488117@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117#issuecomment-4237686463
X-GitHub-Login: descention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is modelsPreset being removed? I quite enjoy having multiple models on the same port using llama.cpp's router mode. Can you use the `device` property in modelsPreset to address which GPU to bind to?
