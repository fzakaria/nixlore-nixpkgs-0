From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: rename services.ollama.models to modelsDir
Date: Fri, 03 Jul 2026 07:52:02 +0000
Message-ID: <537550.c4874019762@nixpkgs.nixlore.dev>
In-Reply-To: <537550@nixpkgs.nixlore.dev>
References: <537550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537550#issuecomment-4874019762
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean that it wasn't obvious from the name that it was a path?

Yes. Models makes it seem like a `list` of models, like loadModels. This would also make it similar to [llama-cpp](https://search.nixos.org/options?channel=26.05&query=llama-cpp#show=option%253Aservices.llama-cpp.modelsDir).
