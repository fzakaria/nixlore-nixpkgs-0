From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.10.0 -> 0.11.0
Date: Tue, 05 Aug 2025 23:21:12 +0000
Message-ID: <431224.c3156905400@nixpkgs.nixlore.dev>
In-Reply-To: <431224@nixpkgs.nixlore.dev>
References: <431224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431224#issuecomment-3156905400
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ollama seems to be failing on `master`:
```
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok      github.com/ollama/ollama/api    0.026s
ok      github.com/ollama/ollama/app/lifecycle  0.017s
ok      github.com/ollama/ollama/cmd    0.042s
--- FAIL: TestConvertAdapter (0.00s)
    --- FAIL: TestConvertAdapter/discollama (0.03s)
        convert_test.go:347: unexpected blk.31.attn_q.weight.lora_a: want 0eb3318b02cd313429bcc7621b539fdbb10240fea190c56c9e5f93fcd37a4e50, got d590e30fb31c8fb02c19f4772d802742dbc5967c63b8d6fac286fb21acbb97fe
        convert_test.go:347: unexpected blk.31.attn_q.weight.lora_b: want 0eb3318b02cd313429bcc7621b539fdbb10240fea190c56c9e5f93fcd37a4e50, got d590e30fb31c8fb02c19f4772d802742dbc5967c63b8d6fac286fb21acbb97fe
        convert_test.go:347: unexpected blk.31.attn_v.weight.lora_a: want 0eb3318b02cd313429bcc7621b539fdbb10240fea190c56c9e5f93fcd37a4e50, got d590e30fb31c8fb02c19f4772d802742dbc5967c63b8d6fac286fb21acbb97fe
        convert_test.go:347: unexpected blk.31.attn_v.weight.lora_b: want 071dcafe89df065d6e1c935ecb8fdf6479b3c202eb912e7da938597673ff5857, got 604eec62a79939ae630b51da811693679c5a9ed3c7fbf49e6699628ad44c1eda
FAIL
FAIL    github.com/ollama/ollama/convert        0.094s
FAIL
```
