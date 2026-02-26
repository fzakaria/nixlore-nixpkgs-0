From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysma: 1.1.1 -> 1.1.3
Date: Thu, 26 Feb 2026 08:43:30 +0000
Message-ID: <494283.c3965033532@nixpkgs.nixlore.dev>
In-Reply-To: <494283@nixpkgs.nixlore.dev>
References: <494283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494283#issuecomment-3965033532
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494283`
Commit: `2492d0593f7212232b4276d1717aa5f3f7ab6a90`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.sma

  :white_check_mark: 4 packages built:

- python313Packages.pysma
- python313Packages.pysma.dist
- python314Packages.pysma
- python314Packages.pysma.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.sma
<pre>=========================== short test summary info ============================
FAILED tests/components/sma/test_config_flow.py::test_form - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.CRE...
FAILED tests/components/sma/test_config_flow.py::test_form_already_configured - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.ABO...
FAILED tests/components/sma/test_config_flow.py::test_dhcp_discovery - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.CRE...
FAILED tests/components/sma/test_config_flow.py::test_dhcp_exceptions[SmaConnectionException-cannot_connect] - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.CRE...
FAILED tests/components/sma/test_config_flow.py::test_dhcp_exceptions[SmaAuthenticationException-invalid_auth] - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.CRE...
FAILED tests/components/sma/test_config_flow.py::test_dhcp_exceptions[SmaReadException-cannot_retrieve_device_info] - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.CRE...
FAILED tests/components/sma/test_config_flow.py::test_dhcp_exceptions[Exception-unknown] - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.CRE...
FAILED tests/components/sma/test_config_flow.py::test_full_flow_reauth - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.ABO...
FAILED tests/components/sma/test_config_flow.py::test_reauth_flow_exceptions[SmaConnectionException-cannot_connect] - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.ABO...
FAILED tests/components/sma/test_config_flow.py::test_reauth_flow_exceptions[SmaAuthenticationException-invalid_auth] - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.ABO...
FAILED tests/components/sma/test_config_flow.py::test_reauth_flow_exceptions[SmaReadException-cannot_retrieve_device_info] - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.ABO...
FAILED tests/components/sma/test_config_flow.py::test_reauth_flow_exceptions[Exception-unknown] - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.ABO...
FAILED tests/components/sma/test_config_flow.py::test_full_flow_reconfigure - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.ABO...
FAILED tests/components/sma/test_config_flow.py::test_full_flow_reconfigure_exceptions[SmaConnectionException-cannot_connect] - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.ABO...
FAILED tests/components/sma/test_config_flow.py::test_full_flow_reconfigure_exceptions[SmaAuthenticationException-invalid_auth] - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.ABO...
FAILED tests/components/sma/test_config_flow.py::test_full_flow_reconfigure_exceptions[SmaReadException-cannot_retrieve_device_info] - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.ABO...
FAILED tests/components/sma/test_config_flow.py::test_full_flow_reconfigure_exceptions[Exception-unknown] - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.ABO...
FAILED tests/components/sma/test_config_flow.py::test_reconfigure_mismatch_id - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.ABO...
======================== 18 failed, 16 passed in 1.56s =========================</pre>
