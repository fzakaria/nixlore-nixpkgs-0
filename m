From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2026.3.1 -> 2026.4.0
Date: Wed, 27 May 2026 15:27:42 +0000
Message-ID: <522802.c4555999172@nixpkgs.nixlore.dev>
In-Reply-To: <522802@nixpkgs.nixlore.dev>
References: <522802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522802#issuecomment-4555999172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would attribute this to but not sure tbh:

```
bitwarden-desktop>   • collector stderr output  dependencies=["npm error code ELSPROBLEMS\nnpm error missing: date-fns@>=2.0.0, required by chartjs-adapter-date-fns@3.0.0\nnpm error invalid: utf-8-validate@6.0.5 /build/source/node_modules/utf-8-validate\nnpm error A complete log of this run can be found in: /build/cache/_logs/2026-05-27T15_18_56_305Z-debug-0.log\n"]
bitwarden-desktop>   • duplicate dependency references  dependencies=["@angular/core@20.3.18","@angular/common@20.3.18","@angular/core@20.3.18","rxjs@7.8.1","@angular/core@20.3.18","rxjs@7.8.1","@angular/compiler@20.3.18","rxjs@7.8.1","@angular/common@20.3.18","@angular/core@20.3.18","@angular/platform-browser@20.3.18","rxjs@7.8.1","@angular/common@20.3.18","@angular/compiler@20.3.18","@angular/core@20.3.18","@angular/platform-browser@20.3.18","@angular/animations@20.3.18","@angular/common@20.3.18","@angular/core@20.3.18","@angular/common@20.3.18","@angular/core@20.3.18","@angular/platform-browser@20.3.18","rxjs@7.8.1","@babel/parser@7.29.2","@babel/types@7.29.0","@jridgewell/gen-mapping@0.3.13","@jridgewell/trace-mapping@0.3.30","@babel/types@7.29.0","@babel/code-frame@7.29.0","@babel/parser@7.29.2","@babel/types@7.29.0","@babel/types@7.29.0","debug@4.4.3","@emotion/serialize@1.3.3","@babel/code-frame@7.29.0","hasown@2.0.2","koa@3.1.2","multer@2.1.1","koa@3.1.2","@microsoft/signalr@10.0.0","node-fetch@2.7.0","bufferutil@4.1.0","utf-8-validate@6.0.5","@angular/common@20.3.18","@angular/core@20.3.18","@angular/forms@20.3.18","chart.js@4.5.1","call-bind-apply-helpers@1.0.2","es-object-atoms@1.1.1","hasown@2.0.2","hasown@2.0.2","debug@4.4.3","chalk@4.1.2","string_decoder@1.1.1","chalk@4.1.2","cli-cursor@3.1.0","chalk@4.1.2","strip-ansi@6.0.1","rxjs@7.8.1","strip-ansi@6.0.1","ansi-styles@4.3.0","string-width@4.2.3","strip-ansi@6.0.1","whatwg-url@14.2.0","whatwg-encoding@3.1.1","debug@4.4.3","https-proxy-agent@7.0.6","bufferutil@4.1.0","utf-8-validate@6.0.5","call-bind-apply-helpers@1.0.2","get-intrinsic@1.3.0","get-intrinsic@1.3.0","call-bound@1.0.4","get-intrinsic@1.3.0","side-channel-map@1.0.1","http-errors@2.0.0","readable-stream@2.3.8","mime-types@3.0.1","@lit/reactive-element@2.1.0","lit-html@3.3.0","string_decoder@1.1.1","@angular/common@20.3.18","@angular/core@20.3.18","@angular/platform-browser@20.3.18","iconv-lite@0.6.3","debug@4.4.3","@types/node@22.19.7","iconv-lite@0.6.3","rxjs@7.8.1","@jridgewell/trace-mapping@0.3.30"]
bitwarden-desktop>   • file source doesn't exist  from=/build/source/apps/desktop/desktop_native/dist/desktop_proxy.linux-x64
bitwarden-desktop>   • file source doesn't exist  from=/build/source/apps/desktop/desktop_native/dist/libprocess_isolation.so
```
