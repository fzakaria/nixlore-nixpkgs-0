From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ollama: build failure on master
Date: Tue, 05 Aug 2025 20:28:39 +0000
Message-ID: <431255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431255
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after https://github.com/NixOS/nixpkgs/pull/431235 has been merged the `ollama` now fails on `checkPhase`:

```
--- FAIL: TestConvertAdapter (0.00s)
    --- FAIL: TestConvertAdapter/discollama (0.02s)
        convert_test.go:347: unexpected blk.31.attn_q.weight.lora_a: want 0eb3318b02cd313429bcc7621b539fdbb10240fea190c56c9e5f93fcd37a4e50, got d590e30fb31c8fb02c19f4772d802742dbc5967c63b8d6fac286fb21acbb97fe
        convert_test.go:347: unexpected blk.31.attn_q.weight.lora_b: want 0eb3318b02cd313429bcc7621b539fdbb10240fea190c56c9e5f93fcd37a4e50, got d590e30fb31c8fb02c19f4772d802742dbc5967c63b8d6fac286fb21acbb97fe
        convert_test.go:347: unexpected blk.31.attn_v.weight.lora_a: want 0eb3318b02cd313429bcc7621b539fdbb10240fea190c56c9e5f93fcd37a4e50, got d590e30fb31c8fb02c19f4772d802742dbc5967c63b8d6fac286fb21acbb97fe
        convert_test.go:347: unexpected blk.31.attn_v.weight.lora_b: want 071dcafe89df065d6e1c935ecb8fdf6479b3c202eb912e7da938597673ff5857, got 604eec62a79939ae630b51da811693679c5a9ed3c7fbf49e6699628ad44c1eda
FAIL
FAIL	github.com/ollama/ollama/convert	0.056s
FAIL
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/431255
