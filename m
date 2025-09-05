From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: fails to build
Date: Fri, 05 Sep 2025 09:18:36 +0000
Message-ID: <440210.c3257668806@nixpkgs.nixlore.dev>
In-Reply-To: <440210@nixpkgs.nixlore.dev>
References: <440210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440210#issuecomment-3257668806
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Onnxruntime is sensitive to the config.cudaSupport flag.
