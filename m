From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.aiomealie: 0.10.2 -> 1.0.1
Date: Fri, 17 Oct 2025 16:42:04 +0000
Message-ID: <452977.c3416323193@nixpkgs.nixlore.dev>
In-Reply-To: <452977@nixpkgs.nixlore.dev>
References: <452977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452977#issuecomment-3416323193
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452977`
Commit: `297547deb89213d53b1e399da8e93b0e17a24f42`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.mealie

  :white_check_mark: 4 packages built:

- python312Packages.aiomealie
- python312Packages.aiomealie.dist
- python313Packages.aiomealie
- python313Packages.aiomealie.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.mealie
<pre>FAILED tests/components/mealie/test_services.py::test_services_connection_error[get_recipes-payload3-get_recipes-MealieConnectionError-HomeAssistantError-Error connecting to Mealie instance] - AssertionError: Regex pattern did not match.
FAILED tests/components/mealie/test_services.py::test_services_connection_error[get_recipes-payload4-get_recipes-MealieNotFoundError-ServiceValidationError-No recipes found matching your search] - AssertionError: Regex pattern did not match.
FAILED tests/components/mealie/test_services.py::test_services_connection_error[import_recipe-payload5-import_recipe-MealieConnectionError-HomeAssistantError-Error connecting to Mealie instance] - AssertionError: Regex pattern did not match.
FAILED tests/components/mealie/test_services.py::test_services_connection_error[import_recipe-payload6-import_recipe-MealieValidationError-ServiceValidationError-Mealie could not import the recipe from the URL] - AssertionError: Regex pattern did not match.
FAILED tests/components/mealie/test_services.py::test_services_connection_error[set_random_mealplan-payload7-random_mealplan-MealieConnectionError-HomeAssistantError-Error connecting to Mealie instance] - AssertionError: Regex pattern did not match.
FAILED tests/components/mealie/test_services.py::test_services_connection_error[set_mealplan-payload8-set_mealplan-MealieConnectionError-HomeAssistantError-Error connecting to Mealie instance] - AssertionError: Regex pattern did not match.
FAILED tests/components/mealie/test_todo.py::test_entities - assert []
FAILED tests/components/mealie/test_todo.py::test_todo_actions[add_item-data0-add_shopping_item] - homeassistant.exceptions.ServiceNotFound: service_not_found
FAILED tests/components/mealie/test_todo.py::test_todo_actions[update_item-data1-update_shopping_item] - homeassistant.exceptions.ServiceNotFound: service_not_found
FAILED tests/components/mealie/test_todo.py::test_todo_actions[remove_item-data2-delete_shopping_item] - homeassistant.exceptions.ServiceNotFound: service_not_found
FAILED tests/components/mealie/test_todo.py::test_add_todo_list_item_error - AssertionError: Regex pattern did not match.
FAILED tests/components/mealie/test_todo.py::test_update_todo_list_item_error - AssertionError: Regex pattern did not match.
FAILED tests/components/mealie/test_todo.py::test_update_non_existent_item - AssertionError: Regex pattern did not match.
FAILED tests/components/mealie/test_todo.py::test_delete_todo_list_item_error - AssertionError: Regex pattern did not match.
FAILED tests/components/mealie/test_todo.py::test_moving_todo_item - AssertionError: assert False
FAILED tests/components/mealie/test_todo.py::test_not_moving_todo_item - AssertionError: assert False
FAILED tests/components/mealie/test_todo.py::test_moving_todo_item_invalid_uid - AssertionError: assert &#x27;unknown_command&#x27; == &#x27;failed&#x27;
FAILED tests/components/mealie/test_todo.py::test_moving_todo_item_invalid_previous_uid - AssertionError: assert &#x27;unknown_command&#x27; == &#x27;failed&#x27;
FAILED tests/components/mealie/test_todo.py::test_runtime_management - AssertionError: assert None is not None
=================== 46 failed, 35 passed, 1 warning in 5.15s ===================</pre>
