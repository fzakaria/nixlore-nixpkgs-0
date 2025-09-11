From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.energyzero: 2.1.1 -> 3.0.0
Date: Thu, 11 Sep 2025 17:42:28 +0000
Message-ID: <442107.c3282040606@nixpkgs.nixlore.dev>
In-Reply-To: <442107@nixpkgs.nixlore.dev>
References: <442107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442107#issuecomment-3282040606
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442107`
Commit: `3faa0fb8b49aeaeaa662c8aeb93d5e7c73f07324`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.energyzero

  :white_check_mark: 4 packages built:

- python312Packages.energyzero
- python312Packages.energyzero.dist
- python313Packages.energyzero
- python313Packages.energyzero.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.energyzero
<pre>ERROR tests/components/energyzero/test_services.py::test_service[end1-start1-incl_vat0-get_energy_prices] - AttributeError: Mock object has no attribute &#x27;energy_prices&#x27;
ERROR tests/components/energyzero/test_services.py::test_service[end1-start1-incl_vat1-get_gas_prices] - AttributeError: Mock object has no attribute &#x27;energy_prices&#x27;
ERROR tests/components/energyzero/test_services.py::test_service[end1-start1-incl_vat1-get_energy_prices] - AttributeError: Mock object has no attribute &#x27;energy_prices&#x27;
ERROR tests/components/energyzero/test_services.py::test_service_validation[config_entry_data0-service_data0-Error-required key not provided .+-get_gas_prices] - AttributeError: Mock object has no attribute &#x27;energy_prices&#x27;
ERROR tests/components/energyzero/test_services.py::test_service_validation[config_entry_data0-service_data0-Error-required key not provided .+-get_energy_prices] - AttributeError: Mock object has no attribute &#x27;energy_prices&#x27;
ERROR tests/components/energyzero/test_services.py::test_service_validation[config_entry_data1-service_data1-Error-required key not provided .+-get_gas_prices] - AttributeError: Mock object has no attribute &#x27;energy_prices&#x27;
ERROR tests/components/energyzero/test_services.py::test_service_validation[config_entry_data1-service_data1-Error-required key not provided .+-get_energy_prices] - AttributeError: Mock object has no attribute &#x27;energy_prices&#x27;
ERROR tests/components/energyzero/test_services.py::test_service_validation[config_entry_data2-service_data2-Error-required key not provided .+-get_gas_prices] - AttributeError: Mock object has no attribute &#x27;energy_prices&#x27;
ERROR tests/components/energyzero/test_services.py::test_service_validation[config_entry_data2-service_data2-Error-required key not provided .+-get_energy_prices] - AttributeError: Mock object has no attribute &#x27;energy_prices&#x27;
ERROR tests/components/energyzero/test_services.py::test_service_validation[config_entry_data3-service_data3-Error-expected bool for dictionary value .+-get_gas_prices] - AttributeError: Mock object has no attribute &#x27;energy_prices&#x27;
ERROR tests/components/energyzero/test_services.py::test_service_validation[config_entry_data3-service_data3-Error-expected bool for dictionary value .+-get_energy_prices] - AttributeError: Mock object has no attribute &#x27;energy_prices&#x27;
ERROR tests/components/energyzero/test_services.py::test_service_validation[config_entry_data4-service_data4-ServiceValidationError-Invalid config entry.+-get_gas_prices] - AttributeError: Mock object has no attribute &#x27;energy_prices&#x27;
ERROR tests/components/energyzero/test_services.py::test_service_validation[config_entry_data4-service_data4-ServiceValidationError-Invalid config entry.+-get_energy_prices] - AttributeError: Mock object has no attribute &#x27;energy_prices&#x27;
ERROR tests/components/energyzero/test_services.py::test_service_validation[config_entry_data5-service_data5-ServiceValidationError-Invalid date provided. Got incorrect date-get_gas_prices] - AttributeError: Mock object has no attribute &#x27;energy_prices&#x27;
ERROR tests/components/energyzero/test_services.py::test_service_validation[config_entry_data5-service_data5-ServiceValidationError-Invalid date provided. Got incorrect date-get_energy_prices] - AttributeError: Mock object has no attribute &#x27;energy_prices&#x27;
ERROR tests/components/energyzero/test_services.py::test_service_validation[config_entry_data6-service_data6-ServiceValidationError-Invalid date provided. Got incorrect date-get_gas_prices] - AttributeError: Mock object has no attribute &#x27;energy_prices&#x27;
ERROR tests/components/energyzero/test_services.py::test_service_validation[config_entry_data6-service_data6-ServiceValidationError-Invalid date provided. Got incorrect date-get_energy_prices] - AttributeError: Mock object has no attribute &#x27;energy_prices&#x27;
ERROR tests/components/energyzero/test_services.py::test_service_called_with_unloaded_entry[get_gas_prices] - AttributeError: Mock object has no attribute &#x27;energy_prices&#x27;
ERROR tests/components/energyzero/test_services.py::test_service_called_with_unloaded_entry[get_energy_prices] - AttributeError: Mock object has no attribute &#x27;energy_prices&#x27;
==================== 1 failed, 2 passed, 38 errors in 3.02s ====================</pre>
