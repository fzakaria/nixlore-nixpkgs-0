From: "CodedNil" <CodedNil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add `syncModels` to remove models not defined in `loadModels`
Date: Thu, 20 Nov 2025 13:22:36 +0000
Message-ID: <463358.c3558040017@nixpkgs.nixlore.dev>
In-Reply-To: <463358@nixpkgs.nixlore.dev>
References: <463358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463358#issuecomment-3558040017
X-GitHub-Login: CodedNil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for doing this! It doesn't currently work for me, getting this error:
```
Nov 20 13:21:41 ratatoskr ollama-model-loader-start[17777]: /nix/store/wf0xz5cdabg4w7mm8nyccfrvqxk9yffh-unit-script-ollama-model-loader-start/bin/ollama-model-loader-start: line 22: ollama: command not found
Nov 20 13:21:41 ratatoskr ollama-model-loader-start[17778]: /nix/store/wf0xz5cdabg4w7mm8nyccfrvqxk9yffh-unit-script-ollama-model-loader-start/bin/ollama-model-loader-start: line 22: awk: command not found
Nov 20 13:21:41 ratatoskr ollama-model-loader-start[17780]: /nix/store/wf0xz5cdabg4w7mm8nyccfrvqxk9yffh-unit-script-ollama-model-loader-start/bin/ollama-model-loader-start: line 22: qwen3:1.7b: command not found
Nov 20 13:21:41 ratatoskr ollama-model-loader-start[17781]: /nix/store/wf0xz5cdabg4w7mm8nyccfrvqxk9yffh-unit-script-ollama-model-loader-start/bin/ollama-model-loader-start: line 22: deepseek-ocr/d: No such file or directory
Nov 20 13:21:41 ratatoskr ollama-model-loader-start[17779]: sed: -e expression #1, char 9: unterminated address regex
Nov 20 13:21:41 ratatoskr ollama-model-loader-start[17782]: /nix/store/wf0xz5cdabg4w7mm8nyccfrvqxk9yffh-unit-script-ollama-model-loader-start/bin/ollama-model-loader-start: line 22: ollama: command not found
```
