From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Tue, 17 Feb 2026 18:07:40 +0000
Message-ID: <491124.c3916294506@nixpkgs.nixlore.dev>
In-Reply-To: <491124@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#issuecomment-3916294506
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > What possible fixes are there for us?
> 
> > 
> 
> > Doing the same here should work.
> 
> 
> 
> Can you please clarify -- doing what? --, I'm unable to understand

~Setting the cmake variables I marked or maybe just adding whisper-cpp as buildInput. Though, I'm not sure if cargo will pick that up.~

~Though, I'm not exactly sure how to achieve that.~

Edit: A look into the [CMakeLists.txt documentation](https://github.com/ggml-org/whisper.cpp/blob/364c77f4ca2737e3287652e0e8a8c6dce3231bba/ggml/CMakeLists.txt) of whisper-cpp indicates that the previously mentioned CMake options are not applicable to this issue.
