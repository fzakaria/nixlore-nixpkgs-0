From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] onnxruntime: 1.22.2 -> 1.23.1
Date: Sat, 11 Oct 2025 16:19:30 +0000
Message-ID: <450587.c3393470366@nixpkgs.nixlore.dev>
In-Reply-To: <450587@nixpkgs.nixlore.dev>
References: <450587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450587#issuecomment-3393470366
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting several of these compilation errors:
```
/build/source/onnxruntime/core/graph/contrib_ops/collective_defs.cc:26:37: error: conversion from 'onnx::OpSchema' to non-scalar type 'onnx::OpSchemaRegistry::OpSchemaRegisterOnce' requested 26 | .TypeAndShapeInferenceFunction([](ONNX_NAMESPACE::InferenceContext& ctx) {
```
