From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.lead: init at 1.0.6-unstable-2026-10-08
Date: Fri, 20 Nov 2026 23:14:22 +0000
Message-ID: <591040.c7052932177@nixpkgs.nixlore.dev>
In-Reply-To: <591040@nixpkgs.nixlore.dev>
References: <591040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591040#issuecomment-7052932177
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591040`
Commit: `b874218b28cb41bbd0a40400e53b1ff511db6529`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- postgresql19Packages.lead

  ✅ 3 packages built:

- cargo-pgrx_0_19_1
- postgresql17Packages.lead
- postgresqlPackages.lead (postgresql18Packages.lead)

---

postgresql19Packages.lead
<pre>   7: &lt;cargo_pgrx[e69ca71715a54bf0]::command::pgrx::CargoPgrxSubCommands as cargo_pgrx[e69ca71715a54bf0]::CommandExecute&gt;::execute&lt;unknown&gt;
      at &lt;unknown source file&gt;:&lt;unknown line&gt;
   8: cargo_pgrx[e69ca71715a54bf0]::main&lt;unknown&gt;
      at &lt;unknown source file&gt;:&lt;unknown line&gt;
   9: std[615bbb0f9884bcaa]::sys::backtrace::__rust_begin_short_backtrace::&lt;fn() -&gt; core[a726354c7c34e2a0]::result::Result&lt;(), eyre[8d1f376dacf40013]::Report&gt;, core[a726354c7c34e2a0]::result::Result&lt;(), eyre[8d1f376dacf40013]::Report&gt;&gt;&lt;unknown&gt;
      at &lt;unknown source file&gt;:&lt;unknown line&gt;
  10: std[615bbb0f9884bcaa]::rt::lang_start::&lt;core[a726354c7c34e2a0]::result::Result&lt;(), eyre[8d1f376dacf40013]::Report&gt;&gt;::{closure#0}&lt;unknown&gt;
      at &lt;unknown source file&gt;:&lt;unknown line&gt;
  11: std[615bbb0f9884bcaa]::rt::lang_start_internal&lt;unknown&gt;
      at &lt;unknown source file&gt;:&lt;unknown line&gt;
  12: main&lt;unknown&gt;
      at &lt;unknown source file&gt;:&lt;unknown line&gt;
  13: __libc_start_call_main&lt;unknown&gt;
      at &lt;unknown source file&gt;:&lt;unknown line&gt;
  14: __libc_start_main_impl&lt;unknown&gt;
      at &lt;unknown source file&gt;:&lt;unknown line&gt;
  15: _start&lt;unknown&gt;
      at &lt;unknown source file&gt;:&lt;unknown line&gt;

Run with COLORBT_SHOW_HIDDEN=1 environment variable to disable frame filtering.</pre>
